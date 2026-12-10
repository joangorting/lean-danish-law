import DkLaw.Basic

namespace DkLaw.D.B20190107405
open DkLaw

def law : Law :=
  ⟨"B20190107405", "/eli/lta/2019/1074", "BEKH",
   "Bekendtgørelse om tilskud til varmepumper der installeres af energitjenesteleverandører hos varmekunder, hvis fjernvarmeforsyning fra et grundbeløbsværk nedlægges", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "11", 1⟩, ⟨"§ 9, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 3", "3", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 16, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 1", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190107405
