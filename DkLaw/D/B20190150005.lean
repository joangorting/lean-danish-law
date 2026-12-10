import DkLaw.Basic

namespace DkLaw.D.B20190150005
open DkLaw

def law : Law :=
  ⟨"B20190150005", "/eli/lta/2019/1500", "BEKH",
   "Bekendtgørelse om politiets tilsyn med dømte seksualforbryderes overholdelse af forbud", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "10", 2⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 18, stk. 3", "19", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190150005
