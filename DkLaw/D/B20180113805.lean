import DkLaw.Basic

namespace DkLaw.D.B20180113805
open DkLaw

def law : Law :=
  ⟨"B20180113805", "/eli/lta/2018/1138", "BEKH",
   "Bekendtgørelse om bevaring og kassation af arkivalier fra provstier og provstiudvalg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "2", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180113805
