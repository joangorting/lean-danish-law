import DkLaw.Basic

namespace DkLaw.D.B19910066605
open DkLaw

def law : Law :=
  ⟨"B19910066605", "/eli/lta/1991/666", "BEKH",
   "Bekendtgørelse om organisation af ungdomsboliger, der er opført med offentlig støtte", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 7, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "19", 0⟩, ⟨"§ 3, stk. 4", "13", 0⟩, ⟨"§ 4, stk. 1", "12", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "12", 1⟩, ⟨"§ 4, stk. 6", "4", 7⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 2", "11", 0⟩, ⟨"§ 8, stk. 5", "11", 5⟩, ⟨"§ 9, stk. 1", "12", 2⟩, ⟨"§ 9, stk. 2", "12", 1⟩, ⟨"§ 9, stk. 2", "12", 2⟩, ⟨"§ 9, stk. 4", "11", 5⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 6", "12", 1⟩, ⟨"§ 10", "11", 5⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13", "12", 3⟩, ⟨"§ 13", "12", 1⟩, ⟨"§ 13", "12", 2⟩, ⟨"§ 13", "8", 2⟩, ⟨"§ 13", "8", 5⟩, ⟨"§ 13", "9", 2⟩, ⟨"§ 13", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 3", "§ 19", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910066605
