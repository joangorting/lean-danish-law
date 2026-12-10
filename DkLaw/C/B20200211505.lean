import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20210079429
import DkLaw.D.B20200211905

namespace DkLaw.C.B20200211505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 20, stk. 1", "A20120010129", "5", 0⟩, ⟨"§ 20, stk. 1", "A20120010129", "6", 0⟩, ⟨"§ 20, stk. 2", "A20120010129", "12", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20210079429", "7", 2⟩, ⟨"§ 14, stk. 1", "A20210079429", "6", 0⟩, ⟨"§ 14, stk. 1", "A20210079429", "97", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "96", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "13", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "14", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "15", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "67", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "27", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "28", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "18", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "29", 0⟩, ⟨"§ 14, stk. 2", "A20210079429", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_B20200211905_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "B20200211905", "7", 5⟩]
def expectedExtFaults_B20200211905_0 : List ParaFault := []
theorem ext_verified_B20200211905_0 : checkExtParaRefsTo DkLaw.D.B20200211905.law extRefs_B20200211905_0 = expectedExtFaults_B20200211905_0 := by decide +kernel

end DkLaw.C.B20200211505
