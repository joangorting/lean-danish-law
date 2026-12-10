import DkLaw.Basic

namespace DkLaw.D.B20130139505
open DkLaw

def law : Law :=
  ⟨"B20130139505", "/eli/lta/2013/1395", "BEKH",
   "Bekendtgørelse om dykkerarbejdets sikre udførelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 6, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 6, []⟩ .leaf)) "28" ⟨"active", 4, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 9, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 10, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "28", 0⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 2", "5", 4⟩, ⟨"§ 5, stk. 2", "5", 5⟩, ⟨"§ 5, stk. 2", "5", 6⟩, ⟨"§ 5, stk. 2", "5", 7⟩, ⟨"§ 5, stk. 2", "5", 8⟩, ⟨"§ 5, stk. 2", "5", 9⟩, ⟨"§ 5, stk. 2", "5", 10⟩, ⟨"§ 9, stk. 5", "5", 3⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 10, stk. 4", "6", 2⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 23", "5", 0⟩, ⟨"§ 25", "5", 0⟩, ⟨"§ 27, stk. 1", "5", 1⟩, ⟨"§ 27, stk. 2", "5", 0⟩, ⟨"§ 27, stk. 3", "5", 0⟩, ⟨"§ 31, stk. 1", "4", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 31, stk. 3", "31", 2⟩, ⟨"§ 32, stk. 2", "9", 2⟩, ⟨"§ 32, stk. 2", "9", 3⟩, ⟨"§ 32, stk. 2", "9", 4⟩, ⟨"§ 32, stk. 3", "11", 0⟩, ⟨"§ 32, stk. 3", "11", 2⟩, ⟨"§ 32, stk. 4", "11", 2⟩, ⟨"§ 32, stk. 5", "16", 0⟩, ⟨"§ 32, stk. 6", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130139505
