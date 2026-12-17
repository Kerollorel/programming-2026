program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: printrecords, totalval
    implicit none

    type(somestr), dimension(:), allocatable :: items
    allocate(items(1))
    items(1)%value = 10.0_rkind
    print *, totalval(items)

    deallocate(items)
    allocate(items(3))
    items%value = [5.0_rkind, 10.0_rkind, 15.0_rkind]
    print *, totalval(items)

    items%value = [-5.0_rkind, 20.0_rkind, 30.0_rkind]
    print *, totalval(items)

    items%value = 0.0_rkind
    print *, totalval(items)
    deallocate(items)

end program main
