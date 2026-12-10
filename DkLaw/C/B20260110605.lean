import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730
import DkLaw.D.A20260075930
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260110605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 59", "A20140043329", "19", 0⟩, ⟨"§ 60, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20260075930_0 : List ExtParaRef := [⟨"§ 2", "A20260075930", "12", 1⟩]
def expectedExtFaults_A20260075930_0 : List ParaFault := []
theorem ext_verified_A20260075930_0 : checkExtParaRefsTo DkLaw.D.A20260075930.law extRefs_A20260075930_0 = expectedExtFaults_A20260075930_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260084229", "21 b", 1⟩, ⟨"§ 22, stk. 1", "A20260084229", "21 b", 1⟩, ⟨"§ 34, stk. 1", "A20260084229", "21 b", 1⟩, ⟨"§ 40, stk. 1", "A20260084229", "21 b", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260110605
