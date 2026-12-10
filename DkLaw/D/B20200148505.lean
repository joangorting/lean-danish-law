import DkLaw.Basic

namespace DkLaw.D.B20200148505
open DkLaw

def law : Law :=
  ⟨"B20200148505", "/eli/lta/2020/1485", "BEKH",
   "Bekendtgørelse om tilskud til investeringer i akvakultur", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 8, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 7, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 11, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "5", 0⟩, ⟨"§ 7", "5", 4⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 7", "12", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 9, stk. 7", "9", 1⟩, ⟨"§ 9, stk. 8", "9", 1⟩, ⟨"§ 9, stk. 9", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 1", "17", 0⟩, ⟨"§ 10, stk. 1", "17", 5⟩, ⟨"§ 10, stk. 2", "11", 4⟩, ⟨"§ 10, stk. 2", "5", 5⟩, ⟨"§ 11, stk. 3", "5", 4⟩, ⟨"§ 11, stk. 4", "5", 6⟩, ⟨"§ 12", "15", 5⟩, ⟨"§ 12", "15", 6⟩, ⟨"§ 12", "14", 2⟩, ⟨"§ 12", "5", 2⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 4", "9", 0⟩, ⟨"§ 15, stk. 6", "5", 4⟩, ⟨"§ 15, stk. 7", "11", 4⟩, ⟨"§ 15, stk. 8", "17", 1⟩, ⟨"§ 16, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 2", "10", 1⟩, ⟨"§ 20, stk. 2", "9", 1⟩, ⟨"§ 20, stk. 2", "9", 2⟩, ⟨"§ 20, stk. 2", "9", 3⟩, ⟨"§ 20, stk. 2", "9", 4⟩, ⟨"§ 20, stk. 2", "9", 5⟩, ⟨"§ 20, stk. 2", "9", 6⟩, ⟨"§ 20, stk. 2", "9", 7⟩, ⟨"§ 20, stk. 2", "9", 8⟩, ⟨"§ 20, stk. 2", "9", 9⟩, ⟨"§ 20, stk. 3", "9", 10⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 7", "10", 1⟩, ⟨"§ 21, stk. 1", "17", 5⟩, ⟨"§ 22, stk. 1", "10", 1⟩, ⟨"§ 22, stk. 3", "10", 0⟩, ⟨"§ 23, stk. 2", "11", 4⟩, ⟨"§ 23, stk. 2", "10", 2⟩, ⟨"§ 24", "10", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 27, stk. 4", "39", 3⟩, ⟨"§ 27, stk. 4", "39", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 27, stk. 4", "§ 39", "missing_para"⟩, ⟨"§ 27, stk. 4", "§ 39", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200148505
