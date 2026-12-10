import DkLaw.Basic

namespace DkLaw.D.B20260068705
open DkLaw

def law : Law :=
  ⟨"B20260068705", "/eli/lta/2026/687", "BEKH",
   "Bekendtgørelse om tilskud til sløjfning af ubenyttede brønde og boringer og til beskyttelsesforanstaltninger til sikring af drikkevand", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 3", "11", 5⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 2", "2", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "2", 2⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 4", "12", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 13, stk. 2", "2", 2⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260068705
