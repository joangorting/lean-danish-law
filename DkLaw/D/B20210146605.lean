import DkLaw.Basic

namespace DkLaw.D.B20210146605
open DkLaw

def law : Law :=
  ⟨"B20210146605", "/eli/lta/2021/1466", "BEKH",
   "Bekendtgørelse om farvandsafmærkning i dansk og grønlandsk afmærkningsområde m.v. (Afmærkningsbekendtgørelsen)", "Afmærkningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210146605
