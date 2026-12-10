import DkLaw.Basic

namespace DkLaw.D.B20200990305
open DkLaw

def law : Law :=
  ⟨"B20200990305", "/eli/retsinfo/2020/9903", "BEKH",
   "BL 5-50 Bestemmelser om luftfartøjsoperatører som ikke er omfattet af EU-AIR-OPS Udgave 6, 25. november 2020", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200990305
