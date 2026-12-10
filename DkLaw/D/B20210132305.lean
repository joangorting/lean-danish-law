import DkLaw.Basic

namespace DkLaw.D.B20210132305
open DkLaw

def law : Law :=
  ⟨"B20210132305", "/eli/lta/2021/1323", "BEKH",
   "Bekendtgørelse om tilskud til fremme af ansøgninger om godkendelse af mindre belastende biocidprodukter eller af aktivstoffer og til betaling af gebyr for ansøgninger om godkendelse af mindre belasten", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "9", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 20", "4", 0⟩, ⟨"§ 24", "18", 0⟩, ⟨"§ 24", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210132305
