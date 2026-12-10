import DkLaw.Basic

namespace DkLaw.D.A20150004829
open DkLaw

def law : Law :=
  ⟨"A20150004829", "/eli/lta/2015/48", "LBKH",
   "Bekendtgørelse af lov om opkrævning og inddrivelse af visse fordringer", "Opkrævnings- og inddrivelsesloven",
   (.node (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 9, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf) "4" ⟨"repealed", 0, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 2", "14", 0⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 4", "14", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "6", 2⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 3", "10", 0⟩, ⟨"§ 13, stk. 4", "10", 0⟩, ⟨"§ 13, stk. 4", "11", 0⟩, ⟨"§ 13, stk. 6", "7", 0⟩, ⟨"§ 13, stk. 6", "10", 0⟩, ⟨"§ 13, stk. 6", "11", 0⟩, ⟨"§ 13, stk. 8", "7", 0⟩, ⟨"§ 13, stk. 9", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 4", "§ 4", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150004829
