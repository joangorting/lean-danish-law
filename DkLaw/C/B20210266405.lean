import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.B20250155905

namespace DkLaw.C.B20210266405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 2, stk. 1", "A20120010129", "5", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 1, stk. 1", "A20260024229", "18 a", 0⟩, ⟨"§ 1, stk. 1", "A20260024229", "18", 1⟩, ⟨"§ 1, stk. 1", "A20260024229", "18 g", 4⟩, ⟨"§ 5, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 5, stk. 1", "A20260024229", "18", 3⟩, ⟨"§ 6, stk. 1", "A20260024229", "18 a", 0⟩, ⟨"§ 12", "A20260024229", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18", 9⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18 g", 5⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 5, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 5, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "96", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_B20250155905_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20250155905", "14", 1⟩, ⟨"§ 12", "B20250155905", "1", 0⟩]
def expectedExtFaults_B20250155905_0 : List ParaFault := []
theorem ext_verified_B20250155905_0 : checkExtParaRefsTo DkLaw.D.B20250155905.law extRefs_B20250155905_0 = expectedExtFaults_B20250155905_0 := by decide +kernel

end DkLaw.C.B20210266405
