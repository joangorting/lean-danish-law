import DkLaw.Basic
import DkLaw.D.A20250043530
import DkLaw.D.B20250106905

namespace DkLaw.C.B20250062205
open DkLaw

def extRefs_A20250043530_0 : List ExtParaRef := [⟨"§ 2", "A20250043530", "5", 1⟩, ⟨"§ 3, stk. 3", "A20250043530", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20250043530", "31", 3⟩]
def expectedExtFaults_A20250043530_0 : List ParaFault := []
theorem ext_verified_A20250043530_0 : checkExtParaRefsTo DkLaw.D.A20250043530.law extRefs_A20250043530_0 = expectedExtFaults_A20250043530_0 := by decide +kernel

def extRefs_B20250106905_0 : List ExtParaRef := [⟨"§ 5", "B20250106905", "12", 0⟩, ⟨"§ 6, stk. 2", "B20250106905", "13", 0⟩]
def expectedExtFaults_B20250106905_0 : List ParaFault := []
theorem ext_verified_B20250106905_0 : checkExtParaRefsTo DkLaw.D.B20250106905.law extRefs_B20250106905_0 = expectedExtFaults_B20250106905_0 := by decide +kernel

end DkLaw.C.B20250062205
