import DkLaw.Basic

namespace DkLaw.D.B20160152905
open DkLaw

def law : Law :=
  ⟨"B20160152905", "/eli/lta/2016/1529", "BEKH",
   "Bekendtgørelse om parkeringsskiver", "Parkeringsskivebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 10, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 4", "7", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 2", "3", 3⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 6", "2", 1⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 7, stk. 9", "7", 7⟩, ⟨"§ 7, stk. 9", "7", 8⟩, ⟨"§ 7, stk. 10", "7", 7⟩, ⟨"§ 8", "7", 10⟩, ⟨"§ 9, stk. 2", "7", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160152905
