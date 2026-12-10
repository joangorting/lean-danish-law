import DkLaw.Basic

namespace DkLaw.D.B19920061205
open DkLaw

def law : Law :=
  ⟨"B19920061205", "/eli/lta/1992/612", "BEKH",
   "Bekendtgørelse om medregning i husstandsindkomsten af indkomster, der ikke er skattepligtige her i landet efter boligstøttelovens § 8, stk. 3", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920061205
