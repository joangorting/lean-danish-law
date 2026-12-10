import DkLaw.Basic

namespace DkLaw.D.B20170139405
open DkLaw

def law : Law :=
  ⟨"B20170139405", "/eli/lta/2017/1394", "BEKH",
   "Bekendtgørelse om erklæringer til brug ved tvangsindlæggelse ved somatisk behandling af varigt inhabile", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170139405
