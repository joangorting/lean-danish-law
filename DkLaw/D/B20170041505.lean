import DkLaw.Basic

namespace DkLaw.D.B20170041505
open DkLaw

def law : Law :=
  ⟨"B20170041505", "/eli/lta/2017/415", "BEKH",
   "Bekendtgørelse om afgrænsning af ejendomskategorier og indfrielse af lån ved overgang til anden ejendomskategori", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "15", 0⟩, ⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 3", "2", 3⟩, ⟨"§ 1, stk. 3", "3", 3⟩, ⟨"§ 2, stk. 1", "3", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "13", 3⟩, ⟨"§ 3, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 12", "9", 2⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 13, stk. 2", "1", 1⟩, ⟨"§ 13, stk. 3", "2", 0⟩, ⟨"§ 13, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "1", 3⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "16", 4⟩, ⟨"§ 17, stk. 3", "16", 0⟩, ⟨"§ 18, stk. 1", "1", 1⟩, ⟨"§ 18, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170041505
