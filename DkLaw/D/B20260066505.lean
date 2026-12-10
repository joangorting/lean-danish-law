import DkLaw.Basic

namespace DkLaw.D.B20260066505
open DkLaw

def law : Law :=
  ⟨"B20260066505", "/eli/lta/2026/665", "BEKH",
   "Bekendtgørelse om gennemførelse af bygge- og anlægsprojekt i forbindelse med etablering af faciliteter til langtrækkende droner på Flyvestation Aalborg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "56", 0⟩, ⟨"§ 4", "221", 0⟩, ⟨"§ 4", "225", 0⟩, ⟨"§ 4", "260", 0⟩, ⟨"§ 4", "368", 2⟩, ⟨"§ 4", "374", 0⟩, ⟨"§ 4", "378", 0⟩, ⟨"§ 4", "387", 2⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 56", "missing_para"⟩, ⟨"§ 4", "§ 221", "missing_para"⟩, ⟨"§ 4", "§ 225", "missing_para"⟩, ⟨"§ 4", "§ 260", "missing_para"⟩, ⟨"§ 4", "§ 368", "missing_para"⟩, ⟨"§ 4", "§ 374", "missing_para"⟩, ⟨"§ 4", "§ 378", "missing_para"⟩, ⟨"§ 4", "§ 387", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260066505
