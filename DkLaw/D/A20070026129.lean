import DkLaw.Basic

namespace DkLaw.D.A20070026129
open DkLaw

def law : Law :=
  ⟨"A20070026129", "/eli/lta/2007/261", "LBKH",
   "Bekendtgørelse af lov om produktansvar", "Produktansvarsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10 a", "2", 0⟩, ⟨"§ 11, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 3", "4", 2⟩, ⟨"§ 11, stk. 3", "4", 4⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070026129
