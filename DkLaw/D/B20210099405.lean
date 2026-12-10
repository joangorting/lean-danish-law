import DkLaw.Basic

namespace DkLaw.D.B20210099405
open DkLaw

def law : Law :=
  ⟨"B20210099405", "/eli/lta/2021/994", "BEKH",
   "Bekendtgørelse om sundhedsrådgivningsaftaler for akvakulturvirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 11, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 3", "12", 2⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "5", 2⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "7", 2⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "16", 6⟩, ⟨"§ 15, stk. 1", "16", 7⟩, ⟨"§ 15, stk. 1", "16", 8⟩, ⟨"§ 15, stk. 1", "16", 10⟩, ⟨"§ 15, stk. 1", "16", 11⟩, ⟨"§ 15, stk. 2", "7", 3⟩, ⟨"§ 15, stk. 2", "7", 4⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 16, stk. 7", "16", 1⟩, ⟨"§ 16, stk. 8", "16", 1⟩, ⟨"§ 16, stk. 9", "4", 1⟩, ⟨"§ 16, stk. 10", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210099405
