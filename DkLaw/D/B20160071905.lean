import DkLaw.Basic

namespace DkLaw.D.B20160071905
open DkLaw

def law : Law :=
  ⟨"B20160071905", "/eli/lta/2016/719", "BEKH",
   "Bekendtgørelse om normalvedtægter for en almen boligorganisation med almene boligafdelinger og indbetalt garantikapital (garantiorganisation)", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160071905
