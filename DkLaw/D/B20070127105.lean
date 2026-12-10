import DkLaw.Basic

namespace DkLaw.D.B20070127105
open DkLaw

def law : Law :=
  ⟨"B20070127105", "/eli/lta/2007/1271", "BEKH",
   "Bekendtgørelse om frivillig sikring i Arbejdsmarkedets Erhvervssygdomssikring", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070127105
