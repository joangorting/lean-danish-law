import DkLaw.Basic
import DkLaw.D.A20210134729
import DkLaw.D.A20250129829
import DkLaw.D.A20260066229

namespace DkLaw.C.B20070155505
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210134729", "64", 3⟩, ⟨"Indledning (hjemmel)", "A20210134729", "63", 3⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 17", "A20250129829", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "11", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260066229", "16", 0⟩, ⟨"§ 14, stk. 2", "A20260066229", "16", 0⟩, ⟨"§ 18", "A20260066229", "16", 0⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.B20070155505
