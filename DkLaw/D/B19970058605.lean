import DkLaw.Basic

namespace DkLaw.D.B19970058605
open DkLaw

def law : Law :=
  ⟨"B19970058605", "/eli/lta/1997/586", "BEKH",
   "Bekendtgørelse om institutioner omfattet af lov om forskning ved arkiver, biblioteker, museer m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970058605
