import DkLaw.Basic

namespace DkLaw.D.A20150158129
open DkLaw

def law : Law :=
  ⟨"A20150158129", "/eli/lta/2015/1581", "LBKH",
   "Bekendtgørelse af lov om okker (Okkerloven)", "Okkerloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "14 a" ⟨"active", 3, []⟩ .leaf) "14 b" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 2", "3", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 4", "3", 0⟩, ⟨"§ 9, stk. 4", "8", 0⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 11, stk. 1", "3", 3⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 13, stk. 2", "3", 2⟩, ⟨"§ 13, stk. 3", "3", 2⟩, ⟨"§ 13, stk. 4", "3", 2⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14 a, stk. 2", "14 a", 1⟩, ⟨"§ 14 a, stk. 3", "14 a", 1⟩, ⟨"§ 14 b", "2", 0⟩, ⟨"§ 14 b", "3", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150158129
