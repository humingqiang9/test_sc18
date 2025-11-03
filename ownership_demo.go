// Go语言资源管理演示代码
// 演示Go语言中的指针、引用和资源管理概念
package main

import (
	"fmt"
)

// 定义一个结构体来演示资源管理
type Resource struct {
	ID   int
	Name string
}

// 演示指针传递（类似Rust的引用）
func modifyResourceByPointer(r *Resource) {
	r.Name = r.Name + " (modified)"
	fmt.Printf("Inside modifyResourceByPointer: %+v\n", *r)
}

// 演示值传递（类似Rust中的所有权转移）
func modifyResourceByValue(r Resource) {
	r.Name = r.Name + " (modified)"
	fmt.Printf("Inside modifyResourceByValue: %+v\n", r)
	// r的修改不会影响原始值
}

// 演示类似Rust中所有权转移的概念
func transferOwnership(r Resource) Resource {
	fmt.Printf("Transferring ownership of: %+v\n", r)
	r.Name = r.Name + " (transferred)"
	return r
}

// 模拟Rust中的Drop trait，使用defer和匿名函数
func demonstrateResourceCleanup() {
	fmt.Println("\n=== 演示资源清理 ===")
	resource := Resource{ID: 1, Name: "Temporary Resource"}
	
	// 使用defer来确保资源清理，类似Rust的drop
	defer func() {
		fmt.Printf("Cleaning up resource: %+v\n", resource)
	}()
	
	fmt.Printf("Using resource: %+v\n", resource)
	// 当函数退出时，defer的清理函数会自动执行
}

// 演示切片的引用行为（类似Rust中的借用）
func demonstrateSliceReference() {
	fmt.Println("\n=== 演示切片引用行为 ===")
	original := []int{1, 2, 3, 4, 5}
	fmt.Printf("Original slice: %v\n", original)
	
	// 切片是引用类型，修改会影响原始数据
	reference := original[1:4]
	fmt.Printf("Reference slice: %v\n", reference)
	
	reference[0] = 999
	fmt.Printf("After modifying reference, original: %v\n", original)
	fmt.Printf("After modifying reference, reference: %v\n", reference)
}

// 演示Go中如何避免"悬垂指针"问题
func demonstrateSafePointerHandling() {
	fmt.Println("\n=== 演示安全的指针处理 ===")
	
	// Go有垃圾回收，不会出现悬垂指针，但我们可以演示安全的指针使用
	r := Resource{ID: 42, Name: "Safe Resource"}
	fmt.Printf("Original resource: %+v\n", r)
	
	// 获取指针
	ptr := &r
	fmt.Printf("Resource via pointer: %+v\n", *ptr)
	
	// 修改通过指针
	(*ptr).Name = "Modified via pointer"
	fmt.Printf("After modification: %+v\n", r)
}

// 演示闭包捕获（类似所有权概念）
func demonstrateClosureCapture() {
	fmt.Println("\n=== 演示闭包捕获 ===")
	
	r := Resource{ID: 100, Name: "Captured Resource"}
	fmt.Printf("Original resource: %+v\n", r)
	
	// 闭包捕获变量
	modifyFunc := func() {
		r.Name = r.Name + " (via closure)"
		fmt.Printf("Inside closure: %+v\n", r)
	}
	
	modifyFunc()
	fmt.Printf("After closure execution: %+v\n", r)
}

func main() {
	fmt.Println("=== Go语言资源管理演示 ===")
	
	// 1. 演示指针传递（类似Rust的借用）
	fmt.Println("\n1. 指针传递（类似借用）:")
	resource1 := Resource{ID: 1, Name: "Resource 1"}
	fmt.Printf("Before: %+v\n", resource1)
	modifyResourceByPointer(&resource1)
	fmt.Printf("After: %+v\n", resource1) // 原始值被修改
	
	// 2. 演示值传递
	fmt.Println("\n2. 值传递:")
	resource2 := Resource{ID: 2, Name: "Resource 2"}
	fmt.Printf("Before: %+v\n", resource2)
	modifyResourceByValue(resource2)
	fmt.Printf("After: %+v\n", resource2) // 原始值未被修改
	
	// 3. 演示所有权转移概念
	fmt.Println("\n3. 所有权转移概念:")
	resource3 := Resource{ID: 3, Name: "Resource 3"}
	fmt.Printf("Before transfer: %+v\n", resource3)
	resource3 = transferOwnership(resource3)
	fmt.Printf("After transfer: %+v\n", resource3)
	
	// 4. 演示资源清理
	demonstrateResourceCleanup()
	
	// 5. 演示切片引用行为
	demonstrateSliceReference()
	
	// 6. 演示安全的指针处理
	demonstrateSafePointerHandling()
	
	// 7. 演示闭包捕获
	demonstrateClosureCapture()
	
	fmt.Println("\n=== Go和Rust在资源管理上的区别 ===")
	fmt.Println("- Go使用垃圾回收，不需要显式的所有权系统")
	fmt.Println("- Go的指针主要用于共享访问，没有借用检查器")
	fmt.Println("- Rust的所有权系统在编译时防止内存安全问题")
	fmt.Println("- Go依赖运行时垃圾回收来管理内存")
}