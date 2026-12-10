import DkLaw.Basic

namespace DkLaw.D.B20200122505
open DkLaw

def law : Law :=
  ⟨"B20200122505", "/eli/lta/2020/1225", "BEKH",
   "Bekendtgørelse om en certificeringsordning for fremmedsprogstolke på sundhedsområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)))) "3" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 3, []⟩ (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 5, []⟩ .leaf)) "35" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node .leaf "39" ⟨"active", 2, []⟩ .leaf))) "4" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 3, []⟩ .leaf) "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 2, []⟩ (.node (.node .leaf "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "10", 4⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 12, stk. 2", "37", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 13", "18", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 16, stk. 1", "16", 2⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 26", "13", 0⟩, ⟨"§ 34, stk. 3", "13", 0⟩, ⟨"§ 35, stk. 1", "34", 0⟩, ⟨"§ 37, stk. 1", "22", 0⟩, ⟨"§ 37, stk. 1", "33", 0⟩, ⟨"§ 38", "35", 1⟩, ⟨"§ 40, stk. 3", "29", 0⟩, ⟨"§ 41", "39", 1⟩, ⟨"§ 41", "40", 0⟩, ⟨"§ 43", "42", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200122505
