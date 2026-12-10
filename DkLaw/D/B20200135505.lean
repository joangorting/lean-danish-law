import DkLaw.Basic

namespace DkLaw.D.B20200135505
open DkLaw

def law : Law :=
  ⟨"B20200135505", "/eli/lta/2020/1355", "BEKH",
   "Bekendtgørelse om tilskud til projekter til fremme af ansøgninger om godkendelse af alternative plantebeskyttelsesmidler samt til betaling af gebyr for ansøgninger om godkendelse af alternative plante", "Alternativbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 20", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200135505
