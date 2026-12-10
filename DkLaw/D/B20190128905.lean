import DkLaw.Basic

namespace DkLaw.D.B20190128905
open DkLaw

def law : Law :=
  ⟨"B20190128905", "/eli/lta/2019/1289", "BEKH",
   "Bekendtgørelse om gevinstgivende spilleautomater i spillehaller og restaurationer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 16, stk. 1", "1", 1⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "3", 2⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 2", "3", 0⟩, ⟨"§ 16, stk. 3", "3", 0⟩, ⟨"§ 20, stk. 2", "19", 2⟩, ⟨"§ 20, stk. 2", "19", 3⟩, ⟨"§ 20, stk. 2", "19", 4⟩, ⟨"§ 21, stk. 1", "2", 0⟩, ⟨"§ 21, stk. 1", "3", 0⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "16", 1⟩, ⟨"§ 21, stk. 1", "16", 3⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 3", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190128905
