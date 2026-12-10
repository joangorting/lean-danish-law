import DkLaw.Basic

namespace DkLaw.D.B20090129805
open DkLaw

def law : Law :=
  ⟨"B20090129805", "/eli/lta/2009/1298", "BEKH",
   "Bekendtgørelse om normalvedtægter for en almen administrationsorganisation med indbetalt garantikapital (garantiorganisation)", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090129805
