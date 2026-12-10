import DkLaw.Basic

namespace DkLaw.D.B20160148905
open DkLaw

def law : Law :=
  ⟨"B20160148905", "/eli/lta/2016/1489", "BEKH",
   "Bekendtgørelse om etablering og drift af havbrug", "Havbrugsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "3", 3⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7", "4", 2⟩, ⟨"§ 7", "4", 3⟩, ⟨"§ 7", "4", 5⟩, ⟨"§ 7", "4", 7⟩, ⟨"§ 7", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160148905
