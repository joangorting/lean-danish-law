import DkLaw.Basic

namespace DkLaw.D.B19930076605
open DkLaw

def law : Law :=
  ⟨"B19930076605", "/eli/lta/1993/766", "BEKH",
   "Bekendtgørelse om dokumentation og udstedelse af licens ved fremstilling og handel med visse varer, der benyttes ved ulovlig fremstilling og handel med narkotika og psykotrope stoffer (prækursorer) m.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930076605
