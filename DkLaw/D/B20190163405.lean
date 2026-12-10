import DkLaw.Basic

namespace DkLaw.D.B20190163405
open DkLaw

def law : Law :=
  ⟨"B20190163405", "/eli/lta/2019/1634", "BEKH",
   "Bekendtgørelse om indberetning af grænseoverskridende ordninger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf)) "20" ⟨"active", 3, []⟩ (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 2", "22", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "28", 2⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "22", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 2", "22", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 3", "17", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "2", 2⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 27, stk. 1", "6", 2⟩, ⟨"§ 27, stk. 1", "22", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 2", "23", 0⟩, ⟨"§ 27, stk. 2", "24", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 1", "27", 3⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "4", 0⟩, ⟨"§ 29, stk. 1", "7", 0⟩, ⟨"§ 29, stk. 8", "29", 5⟩, ⟨"§ 30, stk. 1", "23", 0⟩, ⟨"§ 30, stk. 1", "24", 0⟩, ⟨"§ 30, stk. 1", "26", 0⟩, ⟨"§ 30, stk. 1", "32", 2⟩, ⟨"§ 30, stk. 1", "27", 2⟩, ⟨"§ 30, stk. 1", "27", 1⟩, ⟨"§ 30, stk. 1", "27", 3⟩, ⟨"§ 30, stk. 1", "29", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190163405
