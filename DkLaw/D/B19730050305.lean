import DkLaw.Basic

namespace DkLaw.D.B19730050305
open DkLaw

def law : Law :=
  ⟨"B19730050305", "/eli/lta/1973/503", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende udbetaling af beløb til kommunerne efter merværdiafgiftslovens § 39 stk. 4)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730050305
