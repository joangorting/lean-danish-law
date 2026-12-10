import DkLaw.Basic
import DkLaw.D.A20210115530
import DkLaw.D.A20260043229
import DkLaw.D.B20240076005

namespace DkLaw.C.B20220103705
open DkLaw

def extRefs_A20210115530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210115530", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20210115530", "270", 1⟩]
def expectedExtFaults_A20210115530_0 : List ParaFault := []
theorem ext_verified_A20210115530_0 : checkExtParaRefsTo DkLaw.D.A20210115530.law extRefs_A20210115530_0 = expectedExtFaults_A20210115530_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043229", "43", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20240076005_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20240076005", "14", 1⟩]
def expectedExtFaults_B20240076005_0 : List ParaFault := []
theorem ext_verified_B20240076005_0 : checkExtParaRefsTo DkLaw.D.B20240076005.law extRefs_B20240076005_0 = expectedExtFaults_B20240076005_0 := by decide +kernel

end DkLaw.C.B20220103705
