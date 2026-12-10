import DkLaw.Basic

namespace DkLaw.D.B20260090505
open DkLaw

def law : Law :=
  ⟨"B20260090505", "/eli/lta/2026/905", "BEKH",
   "Bekendtgørelse om gennemførelse af bygge- og anlægsprojekt i forbindelse med etablering af faciliteter til Hærens tunge brigade på Ryes Kaserne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "6 a", 1⟩, ⟨"§ 7", "6 a", 2⟩, ⟨"§ 7", "7", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 2", "1", 0⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 6 a", "missing_para"⟩, ⟨"§ 7", "§ 6 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260090505
