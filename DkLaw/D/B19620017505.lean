import DkLaw.Basic

namespace DkLaw.D.B19620017505
open DkLaw

def law : Law :=
  ⟨"B19620017505", "/eli/lta/1962/175", "BEKH",
   "Bekendtgørelse om motorkøretøjer, der erhversvmæssigt benyttes til befordring af personer. (* 1)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 2", "21", 3⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 5", "49", 0⟩, ⟨"§ 5, stk. 1", "73", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 2", "3", 5⟩, ⟨"§ 19, stk. 2", "4", 1⟩, ⟨"§ 19, stk. 2", "6", 0⟩, ⟨"§ 19, stk. 2", "7", 0⟩, ⟨"§ 19, stk. 2", "8", 0⟩, ⟨"§ 19, stk. 2", "11", 0⟩, ⟨"§ 19, stk. 2", "12", 0⟩, ⟨"§ 19, stk. 2", "16", 0⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 21", "missing_para"⟩, ⟨"§ 3, stk. 5", "§ 49", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 73", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 8", "missing_para"⟩, ⟨"§ 19, stk. 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19620017505
