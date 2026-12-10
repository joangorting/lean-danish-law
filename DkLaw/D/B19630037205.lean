import DkLaw.Basic

namespace DkLaw.D.B19630037205
open DkLaw

def law : Law :=
  ⟨"B19630037205", "/eli/lta/1963/372", "BEKH",
   "Bekendtgørelse om eneretsbevilling til efterforskning og indvinding af kulbrinter m.v. i Danmarks undergrund (Eneretsbevillingen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 8, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 2, stk. 5", "1 a", 0⟩, ⟨"§ 2, stk. 5", "14", 0⟩, ⟨"§ 2, stk. 8", "14", 0⟩, ⟨"§ 5, stk. 1", "12", 5⟩, ⟨"§ 7, stk. 2", "6", 3⟩, ⟨"§ 10, stk. 1", "1 a", 0⟩, ⟨"§ 10, stk. 6", "14", 0⟩, ⟨"§ 10, stk. 6", "1 b", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 5", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 5", "§ 1 a", "missing_para"⟩, ⟨"§ 10, stk. 1", "§ 1 a", "missing_para"⟩, ⟨"§ 10, stk. 6", "§ 1 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19630037205
