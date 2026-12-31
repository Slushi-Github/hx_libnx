// virtmem.h

package switchLib.kernel;

#if !HX_NX
#error "This file should only be compiled for the Nintendo Switch target"
#end


/**
 * VirtmemReservation structure.
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("VirtmemReservation")
@:structAccess
extern class VirtmemReservation {
    @:haxe.warning("-WExternWithExpr")
    public function new() {}
}

/**
 * @author plutoo
 */
@:buildXml('<include name="${haxelib:hx_libnx}/include.xml"/>')
@:include("switch.h")
@:native("Nx")
extern class Virtmem {
    /**
     * Locks the virtual memory manager mutex.
     */
    @:native("virtmemLock")
    extern public static function virtmemLock():Void;

    /**
     * Unlocks the virtual memory manager mutex.
     */
    @:native("virtmemUnlock")
    extern public static function virtmemUnlock():Void;

    /**
     * Finds a random slice of free general purpose address space.
     *
     * The virtual memory manager mutex must be held during the find-and-map process (see
     * virtmemLock and virtmemUnlock).
     *
     * @param size Desired size of the slice (rounded up to page alignment).
     * @param guard_size Desired size of the unmapped guard areas surrounding the slice  (rounded up
     * to page alignment).
     *
     * @see switchLib.kernel.Virtmem.virtmemLock
     * @see switchLib.kernel.Virtmem.virtmemUnlock
     *
     * @return Pointer<Void> Pointer to the slice of address space, or NULL on failure.
     */
    @:native("virtmemFindAslr")
    extern public static function virtmemFindAslr(size:SizeT, guard_size:SizeT):Pointer<Void>;

    /**
     * Finds a random slice of free stack address space.
     *
     * The virtual memory manager mutex must be held during the find-and-map process (see
     * virtmemLock and virtmemUnlock).
     *
     * @param size Desired size of the slice (rounded up to page alignment).
     * @param guard_size Desired size of the unmapped guard areas surrounding the slice  (rounded up
     * to page alignment).
     *
     * @see switchLib.kernel.Virtmem.virtmemLock
     * @see switchLib.kernel.Virtmem.virtmemUnlock
     *
     * @return Pointer<Void> Pointer to the slice of address space, or NULL on failure.
     */
    @:native("virtmemFindStack")
    extern public static function virtmemFindStack(size:SizeT, guard_size:SizeT):Pointer<Void>;

    /**
     * Finds a random slice of free code memory address space.
     *
     * The virtual memory manager mutex must be held during the find-and-map process (see
     * virtmemLock and virtmemUnlock).
     *
     * @param size Desired size of the slice (rounded up to page alignment).
     * @param guard_size Desired size of the unmapped guard areas surrounding the slice  (rounded up
     * to page alignment).
     *
     * @see switchLib.kernel.Virtmem.virtmemLock
     * @see switchLib.kernel.Virtmem.virtmemUnlock
     *
     * @return Pointer<Void> Pointer to the slice of address space, or NULL on failure.
     */
    @:native("virtmemFindCodeMemory")
    extern public static function virtmemFindCodeMemory(size:SizeT, guard_size:SizeT):Pointer<Void>;

    /**
     * Reserves a range of memory address space.
     *
     * The virtual memory manager mutex must be held during the find-and-reserve process (see
     * virtmemLock and virtmemUnlock).
     *
     * @param mem Pointer to the address space slice.
     * @param size Size of the slice.
     *
     * @remark This function is intended to be used in lieu of a memory map operation when the
     * memory won't be mapped straight away.
     * @see switchLib.kernel.Virtmem.virtmemLock
     * @see switchLib.kernel.Virtmem.virtmemUnlock
     *
     * @return Pointer<VirtmemReservation> Pointer to a reservation object, or NULL on failure.
     */
    @:native("virtmemAddReservation")
    extern public static function virtmemAddReservation(mem:CppVoid, size:SizeT):Pointer<VirtmemReservation>;

    /**
     * Releases a memory address space reservation.
     *
     * The virtual memory manager mutex must be held before calling this function (see virtmemLock
     * and virtmemUnlock).
     *
     * @param rv Reservation to release.
     *
     * @see switchLib.kernel.Virtmem.virtmemLock
     * @see switchLib.kernel.Virtmem.virtmemUnlock
     */
    @:native("virtmemRemoveReservation")
    extern public static function virtmemRemoveReservation(rv:Pointer<VirtmemReservation>):Void;
}
