import DkLaw.Basic

namespace DkLaw.D.B20240163005
open DkLaw

def law : Law :=
  ⟨"B20240163005", "/eli/lta/2024/1630", "BEKH",
   "Bekendtgørelse om Advokatnævnets virksomhed ved behandling af klager over advokater m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 8, []⟩ .leaf)) "19" ⟨"active", 8, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "24", 0⟩, ⟨"§ 13, stk. 3", "10", 0⟩, ⟨"§ 13, stk. 3", "19", 6⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 5", "18", 2⟩, ⟨"§ 20, stk. 3", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240163005
