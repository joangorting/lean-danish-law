import DkLaw.Basic

namespace DkLaw.D.B19910011405
open DkLaw

def law : Law :=
  ⟨"B19910011405", "/eli/lta/1991/114", "BEKH",
   "Bekendtgørelse af aftale i henhold til tillægsaftale af 21. august 1990 til den dansk-grønlandske dobbeltbeskatningsaftale af 18. oktober 1979 (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910011405
