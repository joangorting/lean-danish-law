import DkLaw.Basic

namespace DkLaw.D.B20240013305
open DkLaw

def law : Law :=
  ⟨"B20240013305", "/eli/lta/2024/133", "BEKH",
   "Bekendtgørelse om vejning, klassificering og indberetning af markedspriser for slagtekroppe af svin og kvæg", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 4, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 15", "12", 3⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 25", "23", 1⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 28", "26", 0⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 31, stk. 1", "30", 1⟩, ⟨"§ 31, stk. 2", "30", 1⟩, ⟨"§ 33", "30", 3⟩, ⟨"§ 34, stk. 4", "17", 0⟩, ⟨"§ 36, stk. 3", "14", 0⟩, ⟨"§ 36, stk. 3", "34", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240013305
