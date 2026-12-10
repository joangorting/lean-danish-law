import DkLaw.Basic

namespace DkLaw.D.B20050127905
open DkLaw

def law : Law :=
  ⟨"B20050127905", "/eli/lta/2005/1279", "BEKH",
   "Bekendtgørelse om kommunalbestyrelsers og regionsråds pligt til at være i besiddelse af miljøoplysninger ved udlægning af kommunal og regional virksomhed til private", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 5", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050127905
