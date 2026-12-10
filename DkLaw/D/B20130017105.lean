import DkLaw.Basic

namespace DkLaw.D.B20130017105
open DkLaw

def law : Law :=
  ⟨"B20130017105", "/eli/lta/2013/171", "BEKH",
   "Bekendtgørelse om regler for anmeldelse af aftaler m.v. i henhold til konkurrenceloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "11", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 11", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130017105
