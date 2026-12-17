// ============================================================================
// PMR Allocators — GR4 Production Code (Compiler Explorer ready)
// Compile: g++ -std=c++20 -O2 demo3_gr4_examples.cpp -o demo3
// Godbolt: GCC 13+ / Clang 17+ / MSVC 19.36+
//
// ── CE Setup (raw GitHub include) ──────────────────────────────────────────
// 1. Click "Add new..." → "Source" tab
// 2. Name the tab: MemoryAllocators.hpp
// 3. Paste contents from:
//    https://raw.githubusercontent.com/fair-acc/gnuradio4/main/core/include/gnuradio-4.0/MemoryAllocators.hpp
// 4. Select compiler: GCC trunk or Clang 18+ (header uses <print>, <source_location>)
//
// Without the source tab, the fallback definitions below compile with GCC 13+.
// ============================================================================

// ── Try live GR4 header first, fall back to local definitions ──
#if __has_include("MemoryAllocators.hpp")
  #include "MemoryAllocators.hpp"
  #define GR4_HEADER_LIVE 1
#else
  // ── Fallback: minimal self-contained extracts ────────────────────────────
  #include <algorithm>
  #include <bit>
  #include <cstddef>
  #include <cstring>
  #include <memory>
  #include <memory_resource>
  #include <new>
  #include <type_traits>

  namespace gr {
  inline constexpr std::size_t kCacheLine = 64;
  namespace allocator {

  template<typename T, std::size_t alignment = gr::kCacheLine>
  requires(std::has_single_bit(alignment) && alignment >= alignof(T))
  struct Aligned {
      using value_type = T;
      constexpr Aligned() noexcept = default;
      template<typename U>
      constexpr Aligned(const Aligned<U, alignment>&) noexcept {}
      [[nodiscard]] T* allocate(std::size_t n) {
          if (n == 0) return nullptr;
          if (void* p = ::operator new(n * sizeof(T), std::align_val_t{alignment}))
              return static_cast<T*>(p);
          throw std::bad_alloc();
      }
      void deallocate(T* p, std::size_t) noexcept {
          ::operator delete(p, std::align_val_t{alignment});
      }
      template<typename U>
      struct rebind { using other = Aligned<U, alignment>; };
      friend constexpr bool operator==(const Aligned&, const Aligned&) noexcept = default;
  };

  template<typename T> using Default = Aligned<T, kCacheLine>;

  namespace pmr {
  template<class T>
  [[nodiscard]] T* migrate(std::pmr::memory_resource& target_resource,
                           std::pmr::memory_resource& source_resource,
                           T* source_ptr, std::size_t count) {
      if (source_ptr == nullptr || count == 0) return nullptr;
      if (&target_resource == &source_resource) return source_ptr;
      T* target_ptr = static_cast<T*>(
          target_resource.allocate(count * sizeof(T), alignof(T)));
      std::size_t constructed = 0;
      try {
          if constexpr (std::is_trivially_copyable_v<T>) {
              std::memcpy(target_ptr, source_ptr, count * sizeof(T));
              constructed = count;
          } else if constexpr (std::is_nothrow_move_constructible_v<T>) {
              std::uninitialized_move_n(source_ptr, count, target_ptr);
              constructed = count;
          } else {
              for (; constructed < count; ++constructed)
                  std::construct_at(target_ptr + constructed, source_ptr[constructed]);
          }
      } catch (...) {
          if constexpr (!std::is_trivially_destructible_v<T>)
              std::destroy_n(target_ptr, constructed);
          target_resource.deallocate(target_ptr, count * sizeof(T), alignof(T));
          throw;
      }
      if constexpr (!std::is_trivially_destructible_v<T>)
          std::destroy_n(source_ptr, count);
      source_resource.deallocate(source_ptr, count * sizeof(T), alignof(T));
      return target_ptr;
  }
  } // namespace pmr
  } // namespace allocator
  } // namespace gr
  #define GR4_HEADER_LIVE 0
#endif

// ── CountingResource (from GR4 test suite) ────────────────────────────────
// https://raw.githubusercontent.com/fair-acc/gnuradio4/main/core/test/qa_MemoryAllocators.cpp
struct CountingResource : std::pmr::memory_resource {
    std::pmr::memory_resource* upstream{std::pmr::new_delete_resource()};
    std::size_t allocations{0}, deallocations{0};
    std::size_t bytes_allocated{0}, bytes_deallocated{0};

    void* do_allocate(std::size_t bytes, std::size_t alignment) override {
        ++allocations; bytes_allocated += bytes;
        return upstream->allocate(bytes, alignment);
    }
    void do_deallocate(void* p, std::size_t bytes, std::size_t alignment) override {
        ++deallocations; bytes_deallocated += bytes;
        upstream->deallocate(p, bytes, alignment);
    }
    bool do_is_equal(const std::pmr::memory_resource& other) const noexcept override {
        return this == &other;
    }
    bool is_balanced() const {
        return allocations == deallocations && bytes_allocated == bytes_deallocated;
    }
    void print(const char* label) const {
        std::printf("  [%-8s] a=%zu d=%zu bytes=%zu/%zu %s\n",
            label, allocations, deallocations,
            bytes_allocated, bytes_deallocated,
            is_balanced() ? "BALANCED" : "PENDING");
    }
};

#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <string>
#include <vector>

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 1: Aligned<T> — cache-line-aligned vector
// ═══════════════════════════════════════════════════════════════════════════
void demo_aligned() {
    std::printf("══ Demo 1: gr::allocator::Aligned<T> ══\n");
#if GR4_HEADER_LIVE
    std::printf("   (using LIVE GR4 header from GitHub)\n");
#else
    std::printf("   (using local fallback definitions)\n");
#endif
    std::vector<float, gr::allocator::Aligned<float>> data(1024);
    std::iota(data.begin(), data.end(), 0.0f);
    auto addr = reinterpret_cast<std::uintptr_t>(data.data());
    std::printf("  data.data() = %p\n", (void*)data.data());
    std::printf("  aligned to 64B? %s (addr %% 64 = %zu)\n",
        (addr % 64 == 0) ? "YES" : "NO", addr % 64);
    std::printf("  Note: vector<float, Aligned<float>> != vector<float>\n\n");
}

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 2: CountingResource — is_balanced() leak detection
// ═══════════════════════════════════════════════════════════════════════════
void demo_counting() {
    std::printf("══ Demo 2: CountingResource + is_balanced() ══\n");
    CountingResource mr;
    {
        std::pmr::vector<int> v{&mr};
        v.assign({1, 2, 3, 4, 5});
        mr.print("in-scope");
    }
    mr.print("exited");
    assert(mr.is_balanced());
    std::printf("  assert passed\n\n");
}

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 3: pmr::migrate — host → "device" simulation
// ═══════════════════════════════════════════════════════════════════════════
void demo_migrate() {
    std::printf("══ Demo 3: pmr::migrate<T>() — three-path dispatch ══\n");
    CountingResource host_mr, device_mr;
    constexpr std::size_t N = 1000;
    auto* host_ptr = static_cast<double*>(
        host_mr.upstream->allocate(N * sizeof(double), alignof(double)));
    host_mr.allocations++; host_mr.bytes_allocated += N * sizeof(double);
    for (std::size_t i = 0; i < N; ++i) host_ptr[i] = static_cast<double>(i);

    auto* device_ptr = gr::allocator::pmr::migrate<double>(
        device_mr, host_mr, host_ptr, N);

    std::printf("  host balanced=%s, device_ptr[42]=%.0f\n",
        host_mr.is_balanced() ? "yes" : "no", device_ptr[42]);
    device_mr.upstream->deallocate(device_ptr, N * sizeof(double), alignof(double));
    device_mr.deallocations++; device_mr.bytes_deallocated += N * sizeof(double);
    assert(host_mr.is_balanced() && device_mr.is_balanced());
    std::printf("  Both resources balanced\n\n");
}

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 4: Fallback pattern — stack buffer with heap overflow
// ═══════════════════════════════════════════════════════════════════════════
void demo_fallback() {
    std::printf("══ Demo 4: Fallback pattern ══\n");

    // Strict: null_memory_resource as guard
    {
        std::array<std::byte, 512> buf{};
        std::pmr::monotonic_buffer_resource strict{
            buf.data(), buf.size(), std::pmr::null_memory_resource()};
        std::pmr::vector<int> v{&strict};
        v.assign({1, 2, 3, 4, 5});
        std::printf("  Strict: 5 ints OK (within 512B stack buffer)\n");
    }

    // Graceful: heap fallback with measurement
    {
        CountingResource overflow;
        std::array<std::byte, 64> tiny{};
        std::pmr::monotonic_buffer_resource safe{
            tiny.data(), tiny.size(), &overflow};
        std::pmr::vector<int> v{&safe};
        v.resize(1000);
        std::printf("  Graceful: 1000 ints, overflow allocs = %zu\n\n",
            overflow.allocations);
    }
}

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 5: Per-cycle arena — build → use → discard
// ═══════════════════════════════════════════════════════════════════════════
void demo_per_cycle_arena() {
    std::printf("══ Demo 5: Per-cycle arena (build -> use -> discard) ══\n");
    CountingResource heap;
    for (int cycle = 0; cycle < 3; ++cycle) {
        std::pmr::monotonic_buffer_resource arena{4096, &heap};
        std::pmr::vector<std::pmr::string> tags{&arena};
        tags.emplace_back("BEAM:POS:X");
        tags.emplace_back("RF:FREQ");
        tags.emplace_back("TIMING:TRIGGER");
        std::size_t chars = 0;
        for (auto& t : tags) chars += t.size();
        std::printf("  Cycle %d: %zu tags, %zu chars\n", cycle, tags.size(), chars);
    }
    std::printf("  Heap allocs across 3 cycles: %zu\n", heap.allocations);
    std::printf("  Arena resets per cycle — no fragmentation\n\n");
}

// ═══════════════════════════════════════════════════════════════════════════
// DEMO 6: Chained migration — mr1 → mr2 → mr3
// ═══════════════════════════════════════════════════════════════════════════
void demo_chained_migrate() {
    std::printf("══ Demo 6: Chained migration ══\n");
    CountingResource mr1, mr2, mr3;
    constexpr std::size_t N = 256;
    auto* p = static_cast<float*>(
        mr1.upstream->allocate(N * sizeof(float), alignof(float)));
    mr1.allocations++; mr1.bytes_allocated += N * sizeof(float);
    for (std::size_t i = 0; i < N; ++i) p[i] = float(i) * 0.5f;

    p = gr::allocator::pmr::migrate<float>(mr2, mr1, p, N);
    p = gr::allocator::pmr::migrate<float>(mr3, mr2, p, N);
    std::printf("  p[100]=%.1f, mr1 balanced=%s, mr2 balanced=%s\n",
        p[100], mr1.is_balanced() ? "yes" : "no",
        mr2.is_balanced() ? "yes" : "no");
    mr3.upstream->deallocate(p, N * sizeof(float), alignof(float));
    mr3.deallocations++; mr3.bytes_deallocated += N * sizeof(float);
    assert(mr1.is_balanced() && mr2.is_balanced() && mr3.is_balanced());
    std::printf("  All three resources balanced\n\n");
}

int main() {
    std::printf("PMR Allocators — GR4 Examples\n");
    std::printf("Repo:   github.com/fair-acc/gnuradio4\n");
    std::printf("Header: core/include/gnuradio-4.0/MemoryAllocators.hpp\n\n");

    demo_aligned();
    demo_counting();
    demo_migrate();
    demo_fallback();
    demo_per_cycle_arena();
    demo_chained_migrate();

    std::printf("All demos passed.\n");
}
