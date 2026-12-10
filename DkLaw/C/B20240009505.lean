import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329

namespace DkLaw.C.B20240009505
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 3, stk. 1", "A20210128429", "8 a", 1⟩, ⟨"§ 3, stk. 1", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260064129", "108", 0⟩, ⟨"§ 11, stk. 3", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1", "A20260064229", "187", 1⟩, ⟨"Indledning (hjemmel)", "A20260064229", "187", 3⟩, ⟨"Indledning (hjemmel)", "A20260064229", "188", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260079329", "97", 1⟩, ⟨"§ 9, stk. 2", "A20260079329", "97", 2⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20240009505
