import DkLaw.Basic

namespace DkLaw.D.B20100013305
open DkLaw

def law : Law :=
  ⟨"B20100013305", "/eli/lta/2010/133", "BEKH",
   "Bekendtgørelse om asbest i Grønland", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 2, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 4, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "16", 0⟩, ⟨"§ 7, stk. 2", "19", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 12", "25", 2⟩, ⟨"§ 12", "31", 0⟩, ⟨"§ 12", "32", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 1", "19", 0⟩, ⟨"§ 16, stk. 2", "7", 1⟩, ⟨"§ 18, stk. 2", "30", 0⟩, ⟨"§ 22", "26", 1⟩, ⟨"§ 22", "26", 2⟩, ⟨"§ 25, stk. 2", "12", 0⟩, ⟨"§ 26, stk. 1", "25", 1⟩, ⟨"§ 26, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 1", "11", 0⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 35, stk. 3", "3", 1⟩, ⟨"§ 35, stk. 3", "3", 2⟩, ⟨"§ 35, stk. 3", "4", 0⟩, ⟨"§ 35, stk. 3", "5", 0⟩, ⟨"§ 35, stk. 3", "6", 0⟩, ⟨"§ 35, stk. 3", "8", 0⟩, ⟨"§ 35, stk. 3", "11", 0⟩, ⟨"§ 35, stk. 3", "13", 0⟩, ⟨"§ 35, stk. 3", "20", 0⟩, ⟨"§ 35, stk. 3", "23", 0⟩, ⟨"§ 35, stk. 3", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100013305
