import DkLaw.Basic

namespace DkLaw.D.A20110030929
open DkLaw

def law : Law :=
  ⟨"A20110030929", "/eli/lta/2011/309", "LBKH",
   "Bekendtgørelse af lov om værnepligtsorlov og om orlov ved forsvarets udsendelse af lønmodtagere til udlandet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "11 a" ⟨"active", 2, []⟩ (.node (.node .leaf "11 b" ⟨"active", 1, []⟩ .leaf) "12" ⟨"active", 1, []⟩ (.node .leaf "13" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 8", "4", 2⟩, ⟨"§ 8", "5", 3⟩, ⟨"§ 8", "6", 3⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 11 a, stk. 1", "1", 1⟩, ⟨"§ 11 a, stk. 2", "11 a", 1⟩, ⟨"§ 11 b", "2", 0⟩, ⟨"§ 11 b", "3", 0⟩, ⟨"§ 11 b", "5", 0⟩, ⟨"§ 11 b", "11", 0⟩, ⟨"§ 11 b", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20110030929
