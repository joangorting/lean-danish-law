import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329

namespace DkLaw.C.A20240061630
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20240015229", "6", 2⟩, ⟨"§ 5, stk. 5", "A20240015229", "6", 3⟩, ⟨"§ 5, stk. 5", "A20240015229", "12", 0⟩, ⟨"§ 5, stk. 5", "A20240015229", "14", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260064129", "163", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "163 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260064229", "188", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260079329", "11", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.A20240061630
