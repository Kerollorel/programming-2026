program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: printrecords, totalval, val
    implicit none

    type(somestr), dimension(:), allocatable :: items
    allocate(items(1))
    items(1)%value = 10.0_rkind
    items(1)%id = 1_ikind
    print *, totalval(items)
    print *, val(items)

    deallocate(items)
    allocate(items(3))
    items%value = [4.0_rkind, 9.0_rkind, 9.0_rkind]
    items%id = [10_ikind, 20_ikind, 30_ikind]
    print *, totalval(items)
    print *, val(items)

    items%value = [-20.0_rkind, -5.0_rkind, -30.0_rkind]
    items%id = [15_ikind, 25_ikind, 35_ikind]
    print *, totalval(items)
    print *, val(items)

    deallocate(items)

end program main
