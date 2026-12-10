import DkLaw.Basic

namespace DkLaw.D.B20070071705
open DkLaw

def law : Law :=
  ⟨"B20070071705", "/eli/lta/2007/717", "BEKH",
   "Bekendtgørelse om betingelser for at realkreditinstitutter og pengeinstitutter kan få tilladelse til at udstede særligt dækkede obligationer eller særligt dækkede realkreditobligationer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "152 c", 1⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 152 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070071705
