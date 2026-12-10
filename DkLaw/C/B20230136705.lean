import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.B20240111005

namespace DkLaw.C.B20230136705
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064129", "165", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064229", "191", 5⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_B20240111005_0 : List ExtParaRef := [⟨"§ 3", "B20240111005", "11", 1⟩, ⟨"§ 5, stk. 1", "B20240111005", "11", 1⟩, ⟨"§ 5, stk. 1", "B20240111005", "11", 2⟩, ⟨"§ 6, stk. 1", "B20240111005", "11", 1⟩]
def expectedExtFaults_B20240111005_0 : List ParaFault := []
theorem ext_verified_B20240111005_0 : checkExtParaRefsTo DkLaw.D.B20240111005.law extRefs_B20240111005_0 = expectedExtFaults_B20240111005_0 := by decide +kernel

end DkLaw.C.B20230136705
