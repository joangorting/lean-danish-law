import DkLaw.Basic

namespace DkLaw.D.A20060022629
open DkLaw

def law : Law :=
  ⟨"A20060022629", "/eli/lta/2006/226", "LBKH",
   "Bekendtgørelse af lov om værnepligtens opfyldelse ved civilt arbejde", "Militærnægterloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "3 a" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf))) "6" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "79" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "8 a" ⟨"active", 3, []⟩ .leaf)) "8 b" ⟨"active", 1, []⟩ (.node (.node .leaf "8 c" ⟨"active", 5, []⟩ .leaf) "8 d" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3 a, stk. 1", "1", 0⟩, ⟨"§ 3 a, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "8", 1⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060022629
