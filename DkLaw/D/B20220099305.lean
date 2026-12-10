import DkLaw.Basic

namespace DkLaw.D.B20220099305
open DkLaw

def law : Law :=
  ⟨"B20220099305", "/eli/lta/2022/993", "BEKH",
   "Bekendtgørelse om pulje til grøn omstilling af indenrigsfærger II", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 9, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 6", "4", 2⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 10, stk. 7", "11", 0⟩, ⟨"§ 10, stk. 7", "10", 8⟩, ⟨"§ 10, stk. 7", "10", 9⟩, ⟨"§ 10, stk. 8", "14", 2⟩, ⟨"§ 10, stk. 8", "10", 7⟩, ⟨"§ 10, stk. 9", "2", 1⟩, ⟨"§ 11", "10", 8⟩, ⟨"§ 11", "10", 9⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 11", "12", 1⟩, ⟨"§ 11", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 4", "§ 3", "missing_para"⟩, ⟨"§ 11", "§ 3", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220099305
