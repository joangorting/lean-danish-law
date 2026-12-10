import DkLaw.Basic

namespace DkLaw.D.B20180075305
open DkLaw

def law : Law :=
  ⟨"B20180075305", "/eli/lta/2018/753", "BEKH",
   "Bekendtgørelse om registrering, garantistillelse m.v. i Rejsegarantifonden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "20", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "15", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "11", 1⟩, ⟨"§ 9, stk. 1", "11", 3⟩, ⟨"§ 9, stk. 1", "18", 2⟩, ⟨"§ 11, stk. 3", "18", 2⟩, ⟨"§ 11, stk. 4", "9 b", 0⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 1", "12", 4⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "8", 4⟩, ⟨"§ 14, stk. 6", "17", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 2", "9", 0⟩, ⟨"§ 18, stk. 2", "11", 1⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 1", "2", 2⟩, ⟨"§ 23, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 4", "§ 9 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180075305
